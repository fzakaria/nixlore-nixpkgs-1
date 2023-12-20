From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-stage-1: allow non-existent /lib/firmware
Date: Wed, 20 Dec 2023 00:09:21 +0000
Message-ID: <273695.c1863642112@nixpkgs.nixlore.dev>
In-Reply-To: <273695@nixpkgs.nixlore.dev>
References: <273695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273695#issuecomment-1863642112
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main reason for doing it this way is to match the traditional initrd. If we want to make changes, the equivalent change needs to be made to both.
