From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beam_minimal.packages.erlang_27 requires building erlang_26
Date: Tue, 07 Jan 2025 15:49:48 +0000
Message-ID: <322168.c2575629524@nixpkgs.nixlore.dev>
In-Reply-To: <322168@nixpkgs.nixlore.dev>
References: <322168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322168#issuecomment-2575629524
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Easiest thing to do here, just disable exDoc support for beam_minimal. I suggested that here too https://github.com/NixOS/nixpkgs/pull/222407#issuecomment-2575603896. I'll handle this one.
