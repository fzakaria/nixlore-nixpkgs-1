From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.fileset`: Lazier path existence check
Date: Wed, 15 Nov 2023 22:37:14 +0000
Message-ID: <267091.c1813375909@nixpkgs.nixlore.dev>
In-Reply-To: <267091@nixpkgs.nixlore.dev>
References: <267091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267091#issuecomment-1813375909
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it would just fail silently and import the path into the store! This is making me think that we maybe shouldn't do this.

Yes, this in particular.
