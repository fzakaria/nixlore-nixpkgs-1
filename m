From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pbr: fix python 3.12 compatibility; python312Packages.openstackdocstheme: allow for python 3.12; openstack for python 3.12
Date: Mon, 09 Dec 2024 11:15:35 +0000
Message-ID: <362467.r2488495669@nixpkgs.nixlore.dev>
In-Reply-To: <362467@nixpkgs.nixlore.dev>
References: <362467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362467#pullrequestreview-2488495669
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a fix for jenkins-job-builder that isn't a mass-rebuild (https://github.com/NixOS/nixpkgs/pull/363535), so it can be distributed to users more quickly (and also fixes jenkins-job-builder _runtime_ deps). Please rebase on top of that?
