From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ignition: 2.1.1 -> 2.21.0
Date: Tue, 17 Jun 2025 21:35:59 +0000
Message-ID: <417653.c2981907041@nixpkgs.nixlore.dev>
In-Reply-To: <417653@nixpkgs.nixlore.dev>
References: <417653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417653#issuecomment-2981907041
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is wrong, you are using the wrong "ignition" project.
There are several projects called "ignition".
The correct one (the one that is packaged in nixpkgs) is https://github.com/flattool/ignition

The build only "worked" because you didn't invalidate the source hash, so it just used the old 2.1.1 sources.
