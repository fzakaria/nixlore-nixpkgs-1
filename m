From: "abhisheksingh0x558" <abhisheksingh0x558@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrok: support darwin platforms
Date: Sun, 22 Jun 2025 14:23:53 +0000
Message-ID: <418700.c2994244411@nixpkgs.nixlore.dev>
In-Reply-To: <418700@nixpkgs.nixlore.dev>
References: <418700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418700#issuecomment-2994244411
X-GitHub-Login: abhisheksingh0x558
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennyandresen when testing this locally on my intel based mac i am facing an issue while this is run `patchelf --set-interpreter "${interpreter}" "$out/bin/zrok"`. is there a way to handle this gracefully across platforms?
