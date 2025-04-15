From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_oxidized_0.30.1=E2=86=92_0.33.0?=
Date: Tue, 15 Apr 2025 13:47:28 +0000
Message-ID: <398869.c2805119991@nixpkgs.nixlore.dev>
In-Reply-To: <398869@nixpkgs.nixlore.dev>
References: <398869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398869#issuecomment-2805119991
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sidenote: oxidized-script on rubygems had been updated in Jan this year, I made overlay with the following gemfile and have a working installation.

```
source 'https://rubygems.org'

gem 'oxidized', '0.33.0'
gem 'oxidized-web', '0.16.0'
gem 'oxidized-script', '0.7.0'
```
