From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python313Packages.snowplow-tracker: 1.0.4 -> 1.1.0
Date: Mon, 24 Feb 2025 15:01:06 +0000
Message-ID: <384667.c2678722264@nixpkgs.nixlore.dev>
In-Reply-To: <384667@nixpkgs.nixlore.dev>
References: <384667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384667#issuecomment-2678722264
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
>   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 999, in exec_module
       >   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
       >   File "/nix/store/5fla72dsv8ydmprrpbqx2j8gsimshnr2-python3.12-dbt-snowflake-1.9.0/lib/python3.12/site-packages/dbt/adapters/snowflake/__init__.py", line 5, in <module>
       >     from dbt.adapters.snowflake.impl import SnowflakeAdapter
       >   File "/nix/store/5fla72dsv8ydmprrpbqx2j8gsimshnr2-python3.12-dbt-snowflake-1.9.0/lib/python3.12/site-packages/dbt/adapters/snowflake/impl.py", line 59, in <module>
       >     class SnowflakeAdapter(SQLAdapter):
       >   File "/nix/store/5fla72dsv8ydmprrpbqx2j8gsimshnr2-python3.12-dbt-snowflake-1.9.0/lib/python3.12/site-packages/dbt/adapters/snowflake/impl.py", line 80, in SnowflakeAdapter
       >     Capability.MicrobatchConcurrency: CapabilitySupport(support=Support.Full),
       >     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > AttributeError: type object 'Capability' has no attribute 'MicrobatchConcurrency'
```
