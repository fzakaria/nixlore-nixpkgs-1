From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add openssl as explicit buildInput
Date: Thu, 02 Jan 2025 19:24:24 +0000
Message-ID: <370076.c2568262586@nixpkgs.nixlore.dev>
In-Reply-To: <370076@nixpkgs.nixlore.dev>
References: <370076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370076#issuecomment-2568262586
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or a new `with*` option, in the latter case with assertions for incompatible options

So that we assert, that when withHomed is true, we need to have set withOpenSSL?
