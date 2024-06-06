From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.langcodes: 3.3.0 -> 3.4.0
Date: Thu, 06 Jun 2024 10:14:15 +0000
Message-ID: <317702.c2151914855@nixpkgs.nixlore.dev>
In-Reply-To: <317702@nixpkgs.nixlore.dev>
References: <317702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317702#issuecomment-2151914855
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to trigger automated building (ofborg) the commit messages need to start with the package attribute. https://github.com/NixOS/ofborg?tab=readme-ov-file#automatic-building

for python packages, a python version is required, so you'd need.

```
python311Packages.importlib-resources: 6.3.2 -> 6.4.0
```
to build the importlib-resourses for python 3.11

it's possible to specify multiple attributes like:
```
python31{1,2}Packages.importlib-resources: 6.3.2 -> 6.4.0
```
which will build for python 3.11 and python 3.12
