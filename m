From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prowlarr: use DynamicUser again, configure bind mount
Date: Sat, 24 May 2025 14:05:41 +0000
Message-ID: <410531.c2906849890@nixpkgs.nixlore.dev>
In-Reply-To: <410531@nixpkgs.nixlore.dev>
References: <410531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410531#issuecomment-2906849890
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM assuming the formatting is fixed. I think it's good to use a systemd tmpfiles rule to create the directory, it could lead to unexpected behavior (e.g. crashing) otherwise. Thank you! This seems to be what we all had in mind.
