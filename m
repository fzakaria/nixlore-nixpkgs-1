From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: Switch to projectignis for card image downloads
Date: Wed, 28 May 2025 19:32:13 +0000
Message-ID: <411814.r2876215739@nixpkgs.nixlore.dev>
In-Reply-To: <411814@nixpkgs.nixlore.dev>
References: <411814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411814#pullrequestreview-2876215739
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If this is the discussion I've seen and has been brought up here before I disagree. The context that you are missing from that discussion is someone was using a curl script to request every card at once. That is not how edopro works, it uses libcurl to request cards as needed, the most requests that could be sent is if someone opens the deck builder for the first time and tries to load all the cards. This conforms to the wishes of ygopro

> Please download and store all data pulled from this API locally to keep the amount of API calls used to a minimum. Failure to do so may result in either your IP address being blacklisted or the API being rolled back.
https://ygoprodeck.com/api-guide/

We meet this requirement. The cards edopro hosts are low-res and outdated, if this was merged the quality of the application will be lowered.
