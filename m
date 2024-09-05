From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DRAFT] libcosmicAppHook: init
Date: Thu, 05 Sep 2024 14:13:41 +0000
Message-ID: <339287.c2331796098@nixpkgs.nixlore.dev>
In-Reply-To: <339287@nixpkgs.nixlore.dev>
References: <339287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339287#issuecomment-2331796098
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please make sure to explain the motivation in the commit message. At first glance this looks very complicated…

It simplifies building and packaging all apps made with libcosmic, also there is the fact that there was no hook for building libcosmic apps before, so every maintainer freestyled it. This provides a level of standarization.
