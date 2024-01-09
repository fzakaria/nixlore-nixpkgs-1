From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: 1.5.2 -> 1.5.4
Date: Tue, 09 Jan 2024 16:16:01 +0000
Message-ID: <279854.c1883353449@nixpkgs.nixlore.dev>
In-Reply-To: <279854@nixpkgs.nixlore.dev>
References: <279854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279854#issuecomment-1883353449
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `USAGE` section of their script makes reference to functionality that is broken by removing the `models_path` code, could you also patch that out?
