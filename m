From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kagent: init at 0.2.2
Date: Thu, 01 May 2025 20:34:22 +0000
Message-ID: <402856.c2845715326@nixpkgs.nixlore.dev>
In-Reply-To: <402856@nixpkgs.nixlore.dev>
References: <402856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402856#issuecomment-2845715326
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I run the binary it prompts me for the `install` command and then for my `OPENAI` api key. Unfortunately I do not have one of those, but I can confirm that the binary successfully runs.

Actually you can put anything in the env variable and it will work as long as you have a Kubernetes cluster available (you can use kind). Would be great if you can test this 🙂
