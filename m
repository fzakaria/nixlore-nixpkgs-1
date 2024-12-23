From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: remove dead patch causing failures on BSDs
Date: Mon, 23 Dec 2024 14:29:40 +0000
Message-ID: <360044.c2559810101@nixpkgs.nixlore.dev>
In-Reply-To: <360044@nixpkgs.nixlore.dev>
References: <360044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360044#issuecomment-2559810101
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if this can be reverted and re-merged onto staging instead, if there's nothing we can do to get gettext onto master faster? pkgsLLVM is still broken on Linux because of this

it is already in master -- nothing more needs to be done (merge from staging-next -> master happened a couple of minutes before your comment)
