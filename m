From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thrive: init at 1.6.0
Date: Tue, 09 Jun 2026 03:16:01 +0000
Message-ID: <521762.c4655689020@nixpkgs.nixlore.dev>
In-Reply-To: <521762@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762#issuecomment-4655689020
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260609031601.vV_j8A5aDRx6YPqbxGcVRxBktmxwvFJ2W_4GLj6aT6M@z>

Had some issues getting startup through, but it got through -- it'll complain about not finding libraries but ultimately *seems* to get everything together and works fine :)

Think the linux issue was just me making the lld patch darwin-specific -- but please let me know if you face more errors.
