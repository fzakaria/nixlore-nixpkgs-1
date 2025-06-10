From: "SpaceCyclist" <SpaceCyclist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otb: include legacy vcl header file
Date: Tue, 10 Jun 2025 13:20:33 +0000
Message-ID: <410844.c2959242636@nixpkgs.nixlore.dev>
In-Reply-To: <410844@nixpkgs.nixlore.dev>
References: <410844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410844#issuecomment-2959242636
X-GitHub-Login: SpaceCyclist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I am from OTB team. I currently pushed a MR in https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/merge_requests/1076 . When CI is ok, the changes will be merged into the "develop" branch. Thus they will be in the next OTB 10

@imincik :
> I get the same error when building OTB from latest master.

If you want the latest changes (with ITK 5.3 for instance) prefer the "develop" branch. Master one is up-to-date with latest release, not latest changes.

Best regards
