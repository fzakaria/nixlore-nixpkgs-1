From: "Tobix99" <Tobix99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: 2024.12.0 -> 2025.1.2
Date: Mon, 10 Feb 2025 19:14:19 +0000
Message-ID: <378937.c2648997247@nixpkgs.nixlore.dev>
In-Reply-To: <378937@nixpkgs.nixlore.dev>
References: <378937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378937#issuecomment-2648997247
X-GitHub-Login: Tobix99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I rebased onto master to incorporate your fixed to the vaultwarden tests ([Link](https://github.com/NixOS/nixpkgs/pull/380716)), but there is still an error
```
selenium.common.exceptions.ElementClickInterceptedException: Message: Element <button id="newItemDropdown" class="!tw-text-contrast disabled:!tw-text-muted disabled:hover:!tw-text-muted disabled:hover:tw-bg-secondary-300 disabled:hover:tw-border-secondary-300 disabled:hover:tw-no-underline disabled:tw-bg-secondary-300 disabled:tw-border-secondary-300 disabled:tw-cursor-not-allowed focus-visible:tw-ring-2 focus-visible:tw-ring-offset-2 focus-visible:tw-ring-primary-600 focus-visible:tw-z-10 focus:tw-outline-none hover:tw-bg-primary-700 hover:tw-border-primary-700 hover:tw-no-underline tw-bg-primary-600 tw-border-2 tw-border-primary-600 tw-border-solid tw-font-semibold tw-inline-block tw-no-underline tw-px-3 tw-py-1.5 tw-rounded-full tw-text-center tw-transition ng-star-inserted" type="button"> is not clickable at point (1235,44) because another element <p class="tw-mb-2 last:tw-mb-0 !tw-text-sm ng-star-inserted"> obscures it
```
I can try to update the tests further, but you said the tests are working on your machine?

Edit:
I checked your vaultwarden PR and it has the same error in the ofborg log ([Link](https://github.com/NixOS/nixpkgs/pull/380716/checks?check_run_id=36925047484))
