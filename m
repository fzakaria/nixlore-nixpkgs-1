From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.magika: init at 0.5.0
Date: Thu, 29 Feb 2024 19:11:50 +0000
Message-ID: <291462.c1971794106@nixpkgs.nixlore.dev>
In-Reply-To: <291462@nixpkgs.nixlore.dev>
References: <291462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291462#issuecomment-1971794106
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, you can change to master

master however doesn't yet have required version of python-dotenv

you can track python-dotenv PR here
https://nixpk.gs/pr-tracker.html?pr=291461

this explains about staging branch workflow
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging

from looking at changelog of python-dotenv, you should be able to get magika to work with python-dotenv from master
