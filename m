From: "Technetium1" <Technetium1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "firefox: default to speech synthesis enabled"
Date: Sun, 15 Oct 2023 17:40:12 +0000
Message-ID: <261058.c1763457126@nixpkgs.nixlore.dev>
In-Reply-To: <261058@nixpkgs.nixlore.dev>
References: <261058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261058#issuecomment-1763457126
X-GitHub-Login: Technetium1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Accessible **by default** is objectively the **only** correct answer. The proposed solution is backwards. If you want to have a configuration option to avoid that small size increase for whatever reason, go ahead, but **_DO NOT_** make it harder for people with disabilities from the start! Here are some [relevant ethical guidelines](https://digital-strategy.ec.europa.eu/en/policies/web-accessibility) that should be considered.

One of the [goals of Firefox](https://support.mozilla.org/en-US/kb/accessibility-features-firefox) is to be [universally accessible](https://www.washington.edu/doit/what-difference-between-accessible-usable-and-universal-design), and this goes against their intent, which is made very clear by their inclusion and maintenance of the functionality in the first place. If that's not obvious enough, they go out of their way to make [accessibility developer-friendly](https://firefox-source-docs.mozilla.org/devtools-user/accessibility_inspector/), where others do not.

Furthermore, it also goes against the [W3 Web Content Accessibility Guidelines](https://www.w3.org/WAI/WCAG21/quickref/?currentsidebar=%23col_overview&versions=2.0) in many ways.
