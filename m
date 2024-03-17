From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: Remove Darwin bootstrapping hack
Date: Sun, 17 Mar 2024 16:52:43 +0000
Message-ID: <296684.c2002536961@nixpkgs.nixlore.dev>
In-Reply-To: <296684@nixpkgs.nixlore.dev>
References: <296684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296684#issuecomment-2002536961
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good, if the two stdenvs build.  I'm not sure if ofBorg can manage to confirm.  Perhaps also build the other stdenv on the community darwin?  (I see it listing both, rosetta2 surely.)
