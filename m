From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix kodi crosscompile
Date: Sun, 08 Dec 2024 14:28:39 +0000
Message-ID: <362865.c2526068486@nixpkgs.nixlore.dev>
In-Reply-To: <362865@nixpkgs.nixlore.dev>
References: <362865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362865#issuecomment-2526068486
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you split this into two commits; one where you split the vendored deps into separate drvs and one where you use the correct JDK?

Also write in the commit title what each commit does, not what they intend. You can elaborate that this fixes cross in the rest of the commit message.

Also please clarify whether you have tested this on unstable.
