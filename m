From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: 1.26.0 -> 1.31.0, use upstream wrapper
Date: Fri, 12 Jan 2024 17:49:15 +0000
Message-ID: <279285.c1889717503@nixpkgs.nixlore.dev>
In-Reply-To: <279285@nixpkgs.nixlore.dev>
References: <279285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279285#issuecomment-1889717503
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback! I'll re-add the jdk argument to the derivation. Do you think it would be better to just add Java to PATH, or patch the wrapper to not even search PATH and JAVA_PATH, but instead just use the jdk we provide?

PS Do you think we should add a symlink from jdt-language-server to jdtls to help with backwards compat?
