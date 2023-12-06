From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.ddterm: Unable to find GJS
Date: Wed, 06 Dec 2023 10:35:12 +0000
Message-ID: <271803.c1842609985@nixpkgs.nixlore.dev>
In-Reply-To: <271803@nixpkgs.nixlore.dev>
References: <271803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271803#issuecomment-1842609985
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds I'm not sure that line is the problem, because we've already established that it should be dead code. So either it is called nevertheless, which probably indicates that it can't find all necessary dependencies, or something else is going wrong. From the stack trace above it looks like the failure happens when calling a wrapped script, not sure about that though
