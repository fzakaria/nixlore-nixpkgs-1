From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Tue, 12 Mar 2024 16:26:05 +0000
Message-ID: <290808.c1992067860@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1992067860
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some good news! It tooks a customized xnu derivation and some extra dependencies but I think I can see the light at the end of the tunnel.
[Current build log](https://gist.github.com/pcasaretto/48632c2049413a0e811679c8ba010555) mentions failures in unzipping
