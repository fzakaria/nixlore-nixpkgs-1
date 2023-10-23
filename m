From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add settings option
Date: Mon, 23 Oct 2023 18:23:55 +0000
Message-ID: <262731.c1775769009@nixpkgs.nixlore.dev>
In-Reply-To: <262731@nixpkgs.nixlore.dev>
References: <262731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262731#issuecomment-1775769009
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

another upside of the current implementation is the easier tracking why a rule exists. with .rules every declaration ended up in one big file. now it's easier to match the generated files to the module which actually generates them?
