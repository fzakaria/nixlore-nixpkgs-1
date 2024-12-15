From: "msm-code" <msm-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-slack: init at 0.1.4
Date: Sun, 15 Dec 2024 14:23:36 +0000
Message-ID: <358856.c2543893353@nixpkgs.nixlore.dev>
In-Reply-To: <358856@nixpkgs.nixlore.dev>
References: <358856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358856#issuecomment-2543893353
X-GitHub-Login: msm-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think about setting withOlm to `true` by default? This resolves the problems with insecure build with default settings, and still empowers the user to change the build configuration.

From your comment I understand that mautrick-slack maintainers are OK with people using goolm, even though it's not fully supported configuration yet.
