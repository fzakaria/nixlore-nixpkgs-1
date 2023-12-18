From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-stage-1: allow non-existent /lib/firmware
Date: Mon, 18 Dec 2023 15:13:56 +0000
Message-ID: <273695.c1860776530@nixpkgs.nixlore.dev>
In-Reply-To: <273695@nixpkgs.nixlore.dev>
References: <273695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273695#issuecomment-1860776530
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is going to be a problem if other things end up with reasons to put stuff under `/lib`. How much do we want to worry about that?
