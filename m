From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workout-tracker: 0.10.5 -> 0.11.0
Date: Fri, 05 Apr 2024 21:18:21 +0000
Message-ID: <301903.c2040637973@nixpkgs.nixlore.dev>
In-Reply-To: <301903@nixpkgs.nixlore.dev>
References: <301903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301903#issuecomment-2040637973
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1 package built:
workout-tracker

Result of `nixpkgs-review pr 301903` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- workout-tracker

I can start the program. However, there are missing symbols on the web service and I get warnings in the logs.

~~~
11:14PM WRN Not Found app=workout-tracker version=local sha=local module=webserver request.time="2024-04-05 23:14:49.877040905 +0200 CEST" request.method=GET request.host=localhost:8080 request.path=/assets/dist/fontawesome/css/all.min.css request.query="" request.params=map[*:/dist/fontawesome/css/all.min.css] request.route=/assets* request.ip=127.0.0.1 request.referer=http://localhost:8080/user/signin request.length=0 response.time="2024-04-05 23:14:49.877878983 +0200 CEST" response.latency=838.085µs response.status=404 response.length=0
~~~
