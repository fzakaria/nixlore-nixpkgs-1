From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set home directory parent tree permissions to 0755
Date: Sat, 06 Jul 2024 07:15:05 +0000
Message-ID: <324618.r2161491061@nixpkgs.nixlore.dev>
In-Reply-To: <324618@nixpkgs.nixlore.dev>
References: <324618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324618#pullrequestreview-2161491061
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a multi user setting being able to list the content of /home allows you to discover names of other users. This gives you one more piece of information to try to manipulate the system. To prevent this while allowing access to the home directory we can use 751.

Despite the above, I agree that in most settings 755 is more sensible, but making this permission configurable would cover more use scenarios.
