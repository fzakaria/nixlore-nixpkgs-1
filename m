From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11] linux_6_13: init
Date: Thu, 23 Jan 2025 03:46:24 +0000
Message-ID: <375263.c2608786994@nixpkgs.nixlore.dev>
In-Reply-To: <375263@nixpkgs.nixlore.dev>
References: <375263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375263#issuecomment-2608786994
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke all out of tree kernel modules on systems using `linux_latest`. /cc #375605
