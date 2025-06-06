From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] electron{-source,-bin,-chromedriver}: updates
Date: Fri, 06 Jun 2025 14:31:44 +0000
Message-ID: <413995.c2949451149@nixpkgs.nixlore.dev>
In-Reply-To: <413995@nixpkgs.nixlore.dev>
References: <413995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413995#issuecomment-2949451149
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, no it does not.  The make order is way less deterministic than I thought.  (step around 3.3k on the link, around 12.9k in my case)  Or maybe they changed it so much in the update.
