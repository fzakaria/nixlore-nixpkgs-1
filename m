From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: oneapi version support?
Date: Tue, 24 Jun 2025 08:56:51 +0000
Message-ID: <327999.c2999430096@nixpkgs.nixlore.dev>
In-Reply-To: <327999@nixpkgs.nixlore.dev>
References: <327999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327999#issuecomment-2999430096
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @stereomato for your insights! The docker container works fine for me as well, and I see some significant speedups from using the GPU.

I agree that the main missing component in nixpkgs is the oneAPI Base Kit. See also: #74148 and #367722.

For a simple solution that avoids Docker, the oneAPI offline installer may provide the best starting point: https://github.com/NixOS/nixpkgs/issues/74148#issuecomment-1036235004
