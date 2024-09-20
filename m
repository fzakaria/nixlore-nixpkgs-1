From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Feature: [matrix-synapse] postgresql init
Date: Fri, 20 Sep 2024 12:36:35 +0000
Message-ID: <339977.c2363639553@nixpkgs.nixlore.dev>
In-Reply-To: <339977@nixpkgs.nixlore.dev>
References: <339977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339977#issuecomment-2363639553
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The locale topic here was precisely the reason why the ensure* anti-pattern was removed from the synapse module.
See also https://github.com/NixOS/nixpkgs/pull/80447.
