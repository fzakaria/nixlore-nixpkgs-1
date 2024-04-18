From: "fccapria" <fccapria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sandbar: init at v0.1
Date: Thu, 18 Apr 2024 16:57:03 +0000
Message-ID: <304029.c2064556671@nixpkgs.nixlore.dev>
In-Reply-To: <304029@nixpkgs.nixlore.dev>
References: <304029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304029#issuecomment-2064556671
X-GitHub-Login: fccapria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa having changed the package version (from v0.1 to 0.1) during the tar pull phase gives an error.
This is because the package has the v0.1 callsign in the release.
I just edited the commit to put the correct version back.
