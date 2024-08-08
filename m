From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmap: init at 0.36-unstable-2024-08-20
Date: Thu, 08 Aug 2024 20:06:06 +0000
Message-ID: <320346.c2276565099@nixpkgs.nixlore.dev>
In-Reply-To: <320346@nixpkgs.nixlore.dev>
References: <320346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320346#issuecomment-2276565099
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superherointj sorry for the delay on my end, I missed these notifications. I think I addressed all your feedback in the latest force push.

I wasn't sure if there was a better way to version dnsmap vs just `0.36-unstable-$DATE` -- because if you run dnsmap, you'll see the version is still `0.36` in the output -- but there have been commits to the repository since the `0.36` release. So I think my version naming clearly illustrates that the major version is `0.36` but there have been updates to it, therefore it's still "unstable". 

Please let me know if there's any other follow-up needed on my end
