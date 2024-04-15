From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libproxy: 0.4.18 -> 0.5.3
Date: Mon, 15 Apr 2024 05:32:08 +0000
Message-ID: <272353.c2055328888@nixpkgs.nixlore.dev>
In-Reply-To: <272353@nixpkgs.nixlore.dev>
References: <272353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272353#issuecomment-2055328888
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait... that derivation does have glib in build inputs (and it's even shown as detected in the log).  I don't get how that include error happens; I don't expect it's really related to libproxy.

EDIT: pushed a workaround at least: c5910ff40d93
