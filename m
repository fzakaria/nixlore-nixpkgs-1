From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Snapshot cannot play camera stream
Date: Fri, 09 Feb 2024 10:52:58 +0000
Message-ID: <261217.c1935706247@nixpkgs.nixlore.dev>
In-Reply-To: <261217@nixpkgs.nixlore.dev>
References: <261217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261217#issuecomment-1935706247
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The symptoms described in https://github.com/NixOS/nixpkgs/issues/261217#issuecomment-1827940310 sound like they might stem from non-monotonic D-Bus serials. So maybe the issue I was having will be fixed by https://gitlab.gnome.org/GNOME/snapshot/-/merge_requests/194.
