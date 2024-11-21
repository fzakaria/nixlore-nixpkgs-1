From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networking: Update fqdnOrHostName logic to handle empty hostName
Date: Thu, 21 Nov 2024 15:20:58 +0000
Message-ID: <357647.c2491520811@nixpkgs.nixlore.dev>
In-Reply-To: <357647@nixpkgs.nixlore.dev>
References: <357647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357647#issuecomment-2491520811
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the expected use or scenario for an empty string hostname?
The default hostname is `"nixos"`, not `""`, so that leaves me wondering.
