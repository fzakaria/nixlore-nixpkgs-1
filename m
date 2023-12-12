From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-zfs-exporter: Add version label to _build_info
Date: Tue, 12 Dec 2023 09:21:26 +0000
Message-ID: <273316.c1851611060@nixpkgs.nixlore.dev>
In-Reply-To: <273316@nixpkgs.nixlore.dev>
References: <273316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273316#issuecomment-1851611060
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't about prometheus - we very often end up having to pass the same arguments to other go applications or we simply don't and the application doesn't show its version. We have the infrastructure to allow us to handle this properly.
