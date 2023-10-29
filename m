From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtbase: switch to overrideSDK
Date: Sun, 29 Oct 2023 00:23:14 +0000
Message-ID: <263878.c1783951375@nixpkgs.nixlore.dev>
In-Reply-To: <263878@nixpkgs.nixlore.dev>
References: <263878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263878#issuecomment-1783951375
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cleaned up the comments and added a check for null packages. I don’t know how that happens, but doing so fixes evaluation of qt5.qttranslations and allowed the eval check to run and pass locally.
