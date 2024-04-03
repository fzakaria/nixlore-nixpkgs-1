From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: livebook fails to start
Date: Wed, 03 Apr 2024 20:37:00 +0000
Message-ID: <301187.c2035535730@nixpkgs.nixlore.dev>
In-Reply-To: <301187@nixpkgs.nixlore.dev>
References: <301187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301187#issuecomment-2035535730
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your bug report! It seems like the problem happened when starting the IframeEndpoint, the port of which is configured using [`LIVEBOOK_IFRAME_PORT`](https://github.com/livebook-dev/livebook?tab=readme-ov-file#environment-variables)  (and defaults to port 8081). Do you perhaps have something running on port 8081?
