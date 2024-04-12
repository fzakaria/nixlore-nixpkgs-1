From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flet-client-flutter: 0.21.1 -> 0.22.0
Date: Fri, 12 Apr 2024 14:51:18 +0000
Message-ID: <303634.c2051911816@nixpkgs.nixlore.dev>
In-Reply-To: <303634@nixpkgs.nixlore.dev>
References: <303634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303634#issuecomment-2051911816
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically to fetch the lockfile I did the following command:

```
curl -L https://raw.githubusercontent.com/flet-dev/flet/v0.22.0/client/pubspec.lock | yq > pubspec.lock.json
```
