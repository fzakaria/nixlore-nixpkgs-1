From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ollama when specifying acceleration as rocm
Date: Wed, 20 Mar 2024 09:58:18 +0000
Message-ID: <297081.c2009169880@nixpkgs.nixlore.dev>
In-Reply-To: <297081@nixpkgs.nixlore.dev>
References: <297081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297081#issuecomment-2009169880
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand what "removing the cuda stuff" means, or would entail. It seems to me that the error is due to missing libraries that aren't detected (due to ollama's recent update). Isn't the point of rocm to provide those same math functions (like `sinf`) but implemented on amd graphics hardware?
I feel like I'm missing something important here. Could you add some more detail, or direct me somewhere where I could find relevant information? Thank you.
