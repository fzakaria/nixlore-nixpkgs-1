From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: fix build with GCC 14
Date: Thu, 21 Nov 2024 20:10:22 +0000
Message-ID: <357774.c2492169412@nixpkgs.nixlore.dev>
In-Reply-To: <357774@nixpkgs.nixlore.dev>
References: <357774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357774#issuecomment-2492169412
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- shapely: https://github.com/shapely/shapely/pull/1945
- perl DBD mysql has newer version, but those are not compatible with our libmysqlclient
- xmlsec: https://github.com/xmlsec/python-xmlsec/issues/323
- systemtap has a newer version
- cdrtools was moved to http://sf.net/projects/schilytools/files/ (which contains a lot more stuff too)
- cdrkit: #357975
- freerdp: has patches

I will push as soon as it finishes building.
