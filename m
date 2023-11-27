From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP terraform-providers: remove registry dependency
Date: Mon, 27 Nov 2023 23:02:07 +0000
Message-ID: <269106.c1828770636@nixpkgs.nixlore.dev>
In-Reply-To: <269106@nixpkgs.nixlore.dev>
References: <269106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269106#issuecomment-1828770636
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a technical reason why you can't use the TF registry for scalr?

The TF registry for Scalr previously didn't exist. That said, the Scalr registry is the primary source and the TF registry is just a mirror copy.
