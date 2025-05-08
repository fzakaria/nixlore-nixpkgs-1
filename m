From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix update providers script and update aws terraform provider to prove it works
Date: Thu, 08 May 2025 22:00:34 +0000
Message-ID: <405081.c2864519855@nixpkgs.nixlore.dev>
In-Reply-To: <405081@nixpkgs.nixlore.dev>
References: <405081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405081#issuecomment-2864519855
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq I've changed the script as we discussed. And I've run it against aws and it correctly reported no change (since I already included the commit to update it) and I've also added the commit for proxmox where you can see that unstable version is preserved.
