From: "samhh" <samhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turbo: 1.11.3 -> 1.13.2
Date: Tue, 30 Apr 2024 18:20:43 +0000
Message-ID: <301781.c2086411894@nixpkgs.nixlore.dev>
In-Reply-To: <301781@nixpkgs.nixlore.dev>
References: <301781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301781#issuecomment-2086411894
X-GitHub-Login: samhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Several packages disable auto updates, some disable telemetry. I don't think we have a set policy on it, what would you prefer?

Personally I'd prefer to disable both primarily to minimise noise, not only in dev environments where you might not see the telemetry message often but also in CI.
