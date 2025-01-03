From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seabios: disable PIE hardening
Date: Fri, 03 Jan 2025 18:56:12 +0000
Message-ID: <370618.c2569677930@nixpkgs.nixlore.dev>
In-Reply-To: <370618@nixpkgs.nixlore.dev>
References: <370618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370618#issuecomment-2569677930
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, at the moment this change is a no-op for most platforms. It will only start to matter once PIE is on by default.
