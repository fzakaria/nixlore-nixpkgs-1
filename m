From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/chromium: Out of Date Documentation
Date: Mon, 07 Jul 2025 17:15:47 +0000
Message-ID: <423124.c3045975506@nixpkgs.nixlore.dev>
In-Reply-To: <423124@nixpkgs.nixlore.dev>
References: <423124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423124#issuecomment-3045975506
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] but instead the links provided were either incorrect and did not work [...]
>
> [...]
>
> ## Proposed solution
> 
> ### programs.chromium.extensions
> 
> provided
> 
>        1. https://chrome.google.com/webstore/category/extensions
>        2. https://cloud.google.com/docs/chrome-enterprise/policies/?policy=ExtensionInstallForcelist
> 
> replacement
> 
>        1. https://chromewebstore.google.com/category/extensions
>        2. https://chromeenterprise.google/policies/?policy=ExtensionInstallForcelist
> 
> ### programs.chromium.extraOpts
> 
> provided
> 
>        1. https://cloud.google.com/docs/chrome-enterprise/policies/
> 
> replacement
> 
>        1. https://chromeenterprise.google/policies/

I am confused. The current links redirect to your proposed links. They aren't incorrect and work just fine.

> ### programs.chromium.initialPrefs
> 
> provided
> 
>        1. https://www.chromium.org/administrators/configuring-other-preferences/
> 
> replacement
> 
>        1. https://serverfault.com/questions/635202/how-can-i-customize-the-default-settings-when-deploying-google-chrome-for-busine/635203#635203
>        2. https://chromium.googlesource.com/chromium/src/+/32352ad08ee673a4d43e8593ce988b224f6482d3/chrome/common/pref_names.cc
>        3. https://chromium.googlesource.com/chromium/src/+/32352ad08ee673a4d43e8593ce988b224f6482d3/chrome/common/pref_names.h
> 
> _the current link for the above config worked but didnt provide a comprehensive text of the configuration, the replacement urls provide subsequently further details respectively and the user may choose to use the appropriate reference out of the above for the depth of settings they wish to change_

You are proposing to link to an 11-year-old revision of chromium. For reference, that was chromium M40, we are at M138 right now.
Render me even more confused. There have been countless changes to those files since then.
If anything, we could add https://www.chromium.org/developers/design-documents/first-run-customizations/ as link but /shrug
