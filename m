From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Team request - NixOS/browser-maintainers
Date: Wed, 11 Jun 2025 13:35:22 +0000
Message-ID: <415695.c2962742765@nixpkgs.nixlore.dev>
In-Reply-To: <415695@nixpkgs.nixlore.dev>
References: <415695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415695#issuecomment-2962742765
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be fair there is some responsibility of maintainers of those "browsers". These stand-alone web engines often are not fit for general browsers as they might lack proper sandboxing between different processes.

QtWebEngine is used as web view in a ton of applications, some definitely having security implications. So whether they are not a "proper browser" is pointless. If you care about fixing vulnerabilities quickly, you have to update these engines as well.
