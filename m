From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.3.1
Date: Sat, 04 Jan 2025 18:09:24 +0000
Message-ID: <354855.c2571371983@nixpkgs.nixlore.dev>
In-Reply-To: <354855@nixpkgs.nixlore.dev>
References: <354855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354855#issuecomment-2571371983
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Again maybe out of scope, but) given that 9.4.0 is already out and that some science packages (elmerfem/pcl) seemingly will be broken by this upgrade, would it make sense to introduce a vtk_9_2 for now and then in a future PR try the 9.3.x -> 9.4.x upgrade?
