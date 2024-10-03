From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Removing GHC 8.10
Date: Thu, 03 Oct 2024 19:16:25 +0000
Message-ID: <346214.c2392148454@nixpkgs.nixlore.dev>
In-Reply-To: <346214@nixpkgs.nixlore.dev>
References: <346214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346214#issuecomment-2392148454
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving pakcs is non-trivial because it doesn't build on mtl 2.3 even after bumping to 3.7.2. I'll try patching it later as it usually boils down to adding imports for reexports removed in mtl 2.3
