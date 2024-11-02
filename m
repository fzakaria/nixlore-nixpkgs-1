From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dbip-{country,asn,city}-lite: 2024-10 -> 2024-11
Date: Sat, 02 Nov 2024 08:09:03 +0000
Message-ID: <352898.r2411212905@nixpkgs.nixlore.dev>
In-Reply-To: <352898@nixpkgs.nixlore.dev>
References: <352898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352898#pullrequestreview-2411212905
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with my small project

```shellsession
$ curl 'http://127.0.0.1:8080/api/v1/ip?q=73.227.130.85'
{
  "ip": "73.227.130.85",
  "country": "United States",
  "region": "Massachusetts",
  "city": "Cambridge",
  "asn": 7922,
  "organization": "Comcast Cable Communications, LLC"
}

$ echo $IP_CHECKER_CITY_DB
/nix/store/i8aga8wv789c6ainxd5g9sz51ny81skq-dbip-city-lite-2024-11/share/dbip/dbip-city-lite.mmdb
```

Reviewed-by: Guanran928 <Guanran928@users.noreply.github.com>
