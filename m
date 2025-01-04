From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: relax numpy to fix build
Date: Sat, 04 Jan 2025 08:53:33 +0000
Message-ID: <370802.c2570826314@nixpkgs.nixlore.dev>
In-Reply-To: <370802@nixpkgs.nixlore.dev>
References: <370802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370802#issuecomment-2570826314
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build will be fixed but harlequin itself will not work. We are already working on this in https://github.com/NixOS/nixpkgs/pull/365766 and https://github.com/NixOS/nixpkgs/pull/370103

As soon as Textual 1.0 is merged in, I will re-update the Harlequin MR  (or maybe close and open a new one) to fix the build.
