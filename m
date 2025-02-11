From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python312-msal-extentions: fails to install on aarch-darwin
Date: Tue, 11 Feb 2025 16:17:16 +0000
Message-ID: <381170.c2651308598@nixpkgs.nixlore.dev>
In-Reply-To: <381170@nixpkgs.nixlore.dev>
References: <381170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381170#issuecomment-2651308598
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7c30daaa70c03e826547e92034beb90d48de593d is the fix for this issue which is included in the linked PR.
So when the pr is included in unstable it should work for you again
