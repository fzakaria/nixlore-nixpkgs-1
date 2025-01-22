From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: orca-slicer
Date: Wed, 22 Jan 2025 08:46:10 +0000
Message-ID: <375747.c2606619175@nixpkgs.nixlore.dev>
In-Reply-To: <375747@nixpkgs.nixlore.dev>
References: <375747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375747#issuecomment-2606619175
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably you need to replace boost = boost186. `io_service` was removed in 1.87
