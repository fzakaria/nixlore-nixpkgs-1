From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bkcrack: 1.5.0 -> 1.6.0
Date: Sun, 14 Jan 2024 10:03:39 +0000
Message-ID: <278697.c1890905236@nixpkgs.nixlore.dev>
In-Reply-To: <278697@nixpkgs.nixlore.dev>
References: <278697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278697#issuecomment-1890905236
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently you also need to stop passing openmp explicitly in all-packages.nix https://gist.github.com/GrahamcOfBorg/fa07a0b7ef18211903abf6134c39b50d#file-output-path-comparison-L65
