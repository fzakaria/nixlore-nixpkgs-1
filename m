From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/readeck: improve systemd start target
Date: Sun, 25 May 2025 19:21:57 +0000
Message-ID: <410871.c2908027572@nixpkgs.nixlore.dev>
In-Reply-To: <410871@nixpkgs.nixlore.dev>
References: <410871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410871#issuecomment-2908027572
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must admit, the reverse-proxy prod scenario via default localhost/example is (sadly) too real. 
Lets skip that for now. (PR updated, example section untouched). 

The only convenient **and** secure logic that covers all bases would be to mimic the readeck
application itself: generate, if missing => store in secured private /var/lib/readeck directory. 
(Proposal maybe within a separate follow-up PR).
