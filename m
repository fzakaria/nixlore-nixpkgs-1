From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fermyon-spin: 1.2.1 -> 2.1.0
Date: Thu, 21 Dec 2023 08:50:39 +0000
Message-ID: <275786.c1865882273@nixpkgs.nixlore.dev>
In-Reply-To: <275786@nixpkgs.nixlore.dev>
References: <275786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275786#issuecomment-1865882273
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think Spin 1.3.0 works to deploy apps any more since FC moved exclusively to using OCI for app distribution, so losing built in `spin cloud deploy` is ok.

I think as a follow up we’ll need to package the cloud plugin (fermyon/cloud-plugin) and potentially add a module to allow folks to install it easily.
