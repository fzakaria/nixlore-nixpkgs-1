From: "malteneuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Ollama-webui package and service for Mixtral
Date: Fri, 12 Jan 2024 21:32:51 +0000
Message-ID: <275448.c1889976516@nixpkgs.nixlore.dev>
In-Reply-To: <275448@nixpkgs.nixlore.dev>
References: <275448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275448#issuecomment-1889976516
X-GitHub-Login: malteneuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trzpiot I wanted to add an automatic NixOS test (since the ollama-webui needs to closely follow ollama; otherwise it broke a few times), but i haven't had time to learn to setup this up. Maybe a manual test would suffice for now to get it merged. Thanks for redirecting me to the existing ollama service (someone was faster ;) but i still would like to add some more knobs to make Ollama be deployable to a home lab server).

@mschwaig Thanks for testing it out. I pushed similar fixes to yours into the MR. I will try to test the setup during the weekend. Maybe you could do the same?
