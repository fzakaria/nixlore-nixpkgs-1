From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux kernel: prefer zstd where possible
Date: Mon, 15 Apr 2024 05:08:49 +0000
Message-ID: <302300.c2055203617@nixpkgs.nixlore.dev>
In-Reply-To: <302300@nixpkgs.nixlore.dev>
References: <302300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302300#issuecomment-2055203617
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To shed some light on the other side here: Has anyone checked if we gain any measurable advantages by using zstd? I.e. is compression or decompression significantly quicker? If there are no real advantages, increasing the closure size is IMHO pointless.
