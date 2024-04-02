From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daytona-bin: init at 0.9.0
Date: Tue, 02 Apr 2024 15:58:51 +0000
Message-ID: <293826.c2032447450@nixpkgs.nixlore.dev>
In-Reply-To: <293826@nixpkgs.nixlore.dev>
References: <293826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293826#issuecomment-2032447450
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Tpuljak  I want to clarify a few things.

In the NixOS/Nixpkgs ecosystem, maintainer refers to the person responsible for maintenance (tracking upstream updates and eliminating errors that occur in this ecosystem). Maintainers don't stand for upstream developers.

If your company's business operation model prompts you to maintain related packages on various distributions all by employees, you can ask employees to open a new PR and add them to the maintainer-list (or on behalf of your company's identity). But at the same time, I should note that Nixpkgs does not prevent anyone else who wants to maintain it from adding their name to the `meta.maintainers` field of the package.

In the case of maintenance by others, as long as your software functions properly on this platform, we may not consider the rest of your business plan as a blocker for any of our actions (unless this conflicts with laws and regulations). In other words, we may not wait for your permission for some actions. We may also not use your partnership model to communicate with you. Please tolerate Nixpkgs's operating mode, regards.
