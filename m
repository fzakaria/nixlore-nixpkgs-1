From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zed-editor-fhs`: mismatch with `zed-editor` about provided packages and outputs
Date: Sun, 15 Jun 2025 14:00:48 +0000
Message-ID: <412912.c2973897415@nixpkgs.nixlore.dev>
In-Reply-To: <412912@nixpkgs.nixlore.dev>
References: <412912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412912#issuecomment-2973897415
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why would `remote_server` not be in the FHS version?

They aren't even in the same output, the only reason we haven't split remote_server into a separate package and instead used a separate output in the same package is to reduce compile time (as Zed and remote_editor share some crates).
